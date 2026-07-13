import { create } from "zustand";
import { type RoleKey, ROLES } from "@/types/role";

interface AuthState {
  currentRole: RoleKey | null;
  currentPage: string;
  selectedWoId: string | null;
  login: (role: RoleKey) => void;
  logout: () => void;
  setPage: (page: string) => void;
  selectWorkOrder: (id: string | null) => void;
  canSee: (page: string) => boolean;
  canDo: (action: string) => boolean;
}

export const useAuthStore = create<AuthState>((set, get) => ({
  currentRole: null,
  currentPage: "workorders",
  selectedWoId: null,

  login: (role) =>
    set({
      currentRole: role,
      currentPage: ROLES[role].pages[0] || "workorders",
      selectedWoId: null,
    }),

  logout: () =>
    set({
      currentRole: null,
      currentPage: "workorders",
      selectedWoId: null,
    }),

  setPage: (page) => {
    const { currentRole } = get();
    if (currentRole && ROLES[currentRole].pages.includes(page)) {
      set({ currentPage: page });
    }
  },

  selectWorkOrder: (id) => set({ selectedWoId: id, currentPage: "wodetail" }),

  canSee: (page) => {
    const { currentRole } = get();
    return currentRole ? ROLES[currentRole].pages.includes(page) : false;
  },

  canDo: (action) => {
    const { currentRole } = get();
    return currentRole ? ROLES[currentRole].actions.includes(action) : false;
  },
}));
