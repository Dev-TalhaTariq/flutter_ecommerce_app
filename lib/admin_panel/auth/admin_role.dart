enum AdminRole { ceo, manager, agent, none }

AdminRole roleFromString(String? value) {
  switch (value?.trim().toLowerCase()) {
    case 'ceo':
      return AdminRole.ceo;
    case 'manager':
      return AdminRole.manager;
    case 'agent':
      return AdminRole.agent;
    default:
      return AdminRole.none;
  }
}

String roleLabel(AdminRole role) {
  switch (role) {
    case AdminRole.ceo:
      return "CEO / GM";
    case AdminRole.manager:
      return "Manager";
    case AdminRole.agent:
      return "Agent";
    case AdminRole.none:
      return "No Access";
  }
}


enum Permission {
  viewDashboard,
  viewOrders,
  updateOrders,
  deleteOrders,
  viewProducts,
  editProducts,
  deleteProducts,
  viewCustomers,
  viewAnalytics,
  manageSettings,
  manageAdmins,
  viewChats,
}

const Map<AdminRole, Set<Permission>> _rolePermissions = {
  AdminRole.ceo: {
    Permission.viewDashboard,
    Permission.viewOrders,
    Permission.updateOrders,
    Permission.deleteOrders,
    Permission.viewProducts,
    Permission.editProducts,
    Permission.deleteProducts,
    Permission.viewCustomers,
    Permission.viewAnalytics,
    Permission.manageSettings,
    Permission.manageAdmins,
    Permission.viewChats,
  },
  AdminRole.manager: {
    Permission.viewDashboard,
    Permission.viewOrders,
    Permission.updateOrders,
    Permission.deleteOrders,
    Permission.viewProducts,
    Permission.editProducts,
    Permission.viewCustomers,
    Permission.viewAnalytics,
    Permission.viewChats,
  },
  AdminRole.agent: {
    Permission.viewDashboard,
    Permission.viewOrders,
    Permission.updateOrders,
    Permission.viewChats,
  },
  AdminRole.none: {},
};

bool roleCan(AdminRole role, Permission permission) {
  return _rolePermissions[role]?.contains(permission) ?? false;
}
