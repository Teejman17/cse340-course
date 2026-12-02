import db from './db.js';

const addVolunteer = async (userId, projectId) => {
    const query = `
        INSERT INTO user_project (user_id, project_id)
        VALUES ($1, $2)
        ON CONFLICT (user_id, project_id) DO NOTHING
        RETURNING user_id, project_id
    `;

    const queryParams = [userId, projectId];

    const result = await db.query(query, queryParams);

    return result.rows[0] || null;
};

const deleteVolunteer = async (userId, projectId) => {
    const query = `
        DELETE FROM user_project
        WHERE user_id = $1 AND project_id = $2
        RETURNING user_id, project_id
    `;

    const queryParams = [userId, projectId];

    const result = await db.query(query, queryParams);
    
    if (result.rows.length === 0) {
        throw new Error('Failed to remove volunteer');
    }

    return result.rows[0];
};

const getVolunteers = async (projectId) => {
    const query = `
        SELECT * FROM user_project
        WHERE project_id = $1
    `;

    const result = await db.query(query, [projectId]);
    return result.rows;
};

const verifyVolunteer = async (userId, projectId) => {
    const query = `
        SELECT 1 FROM user_project
        WHERE user_id = $1 AND project_id = $2
    `;

    const queryParams = [userId, projectId];

    const result = await db.query(query, queryParams);
    return result.rows.length > 0;
};

const getProjects = async (userId) => {
    const query = `
        SELECT * FROM user_project
        WHERE user_id = $1
    `;

    const result = await db.query(query, [userId]);
    return result.rows;
};

const getVolunteerProjectsByUserId = async (userId) => {
    const query = `
        SELECT
            projects.project_id,
            projects.title,
            projects.description,
            projects.date,
            projects.location,
            projects.organization_id,
            organizations.name AS organization_name
        FROM user_project
        JOIN projects ON user_project.project_id = projects.project_id
        JOIN organizations ON projects.organization_id = organizations.organization_id
        WHERE user_project.user_id = $1
        ORDER BY projects.date ASC, projects.project_id ASC
    `;
    const result = await db.query(query, [userId]);
    return result.rows;
};

export { addVolunteer, deleteVolunteer, verifyVolunteer, getVolunteers, getProjects, getVolunteerProjectsByUserId };