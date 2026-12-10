package com.internship.service;

import com.internship.model.InternshipApplication;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;

public class ApplicationService {
    private static final List<InternshipApplication> applications =
            new CopyOnWriteArrayList<>();

    public void submit(InternshipApplication application) {
        applications.add(application);
    }

    public List<InternshipApplication> findByUsername(String username) {
        List<InternshipApplication> result = new ArrayList<>();
        for (InternshipApplication application : applications) {
            if (application.getUsername().equals(username)) {
                result.add(application);
            }
        }
        return result;
    }
}
