package android.content.pm;

import java.util.ArrayList;

public class PackageParser {
    public static final class Package {
        public String packageName;
        public ArrayList<Activity> activities;
        public ArrayList<Activity> receivers;
        public ArrayList<Service> services;
        public ArrayList<Provider> providers;
    }

    public static final class Activity {
        public ActivityInfo info;
    }

    public static final class Service {
        public ServiceInfo info;
    }

    public static final class Provider {
        public ProviderInfo info;
    }
}
