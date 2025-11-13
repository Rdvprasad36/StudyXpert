-- Create admin_materials table
CREATE TABLE admin_materials (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    admin_id UUID NOT NULL REFERENCES admin_profiles(id) ON DELETE CASCADE,
    subject TEXT NOT NULL,
    chapter TEXT NOT NULL,
    type TEXT NOT NULL CHECK (type IN ('question bank', 'material', 'ppt')),
    file_url TEXT NOT NULL,
    show BOOLEAN DEFAULT FALSE,
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create user_materials table
CREATE TABLE user_materials (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    user_id UUID NOT NULL REFERENCES student_profiles(id) ON DELETE CASCADE,
    material_id UUID NOT NULL REFERENCES admin_materials(id) ON DELETE CASCADE,
    saved_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, material_id)
);

-- Enable RLS
ALTER TABLE admin_materials ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_materials ENABLE ROW LEVEL SECURITY;

-- Policies for admin_materials
-- Admins can insert their own materials
CREATE POLICY "Admins can insert their own materials" ON admin_materials
    FOR INSERT WITH CHECK (auth.uid() = admin_id);

-- Admins can update their own materials
CREATE POLICY "Admins can update their own materials" ON admin_materials
    FOR UPDATE USING (auth.uid() = admin_id);

-- Admins can view their own materials
CREATE POLICY "Admins can view their own materials" ON admin_materials
    FOR SELECT USING (auth.uid() = admin_id);

-- Students can view materials where show = true
CREATE POLICY "Students can view shown materials" ON admin_materials
    FOR SELECT USING (show = true);

-- Policies for user_materials
-- Students can insert their own saved materials
CREATE POLICY "Students can insert their own saved materials" ON user_materials
    FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Students can view their own saved materials
CREATE POLICY "Students can view their own saved materials" ON user_materials
    FOR SELECT USING (auth.uid() = user_id);

-- Students can delete their own saved materials
CREATE POLICY "Students can delete their own saved materials" ON user_materials
    FOR DELETE USING (auth.uid() = user_id);
