import { addVolunteer, deleteVolunteer } from '../models/volunteers.js';

const addProjectVolunteer = async (req, res) => {
    const userId = req.session.user.user_id;
    const projectId = req.params.projectId;

    try {
        await addVolunteer(userId, projectId);
        req.flash('success', 'Volunteer added successfully');
        res.redirect(`/project/${projectId}`);

    } catch (error) {
        console.error('Error adding volunteer:', error);
        req.flash('error', 'An error occurred while adding volunteer.');
        res.redirect(`/project/${projectId}`);
    }
};

const deleteProjectVolunteer = async (req, res) => {
    const userId = req.session.user.user_id;
    const projectId = req.params.projectId;

    try {
        await deleteVolunteer(userId, projectId);
        req.flash('success', 'Volunteer has been deleted.');
        res.redirect('/dashboard');
    } catch (error) {
        console.error('Error deleting volunteer:', error);
        req.flash('error', 'An error occurred while deleting volunteer.');
        res.redirect('/dashboard');

    }
};

export { addProjectVolunteer, deleteProjectVolunteer };