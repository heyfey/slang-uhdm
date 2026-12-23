package p;
class obj_c; endclass
typedef enum {NEVER, STARTED} st_e;
typedef enum {DEEP, SHALLOW} pol_e;
class cop;
  st_e m_recur_states[obj_c][obj_c][pol_e];
  virtual function st_e object_copied(obj_c lhs, obj_c rhs, pol_e recursion);
    if (!m_recur_states.exists(rhs)) begin
      return NEVER;
    end
    else if (!m_recur_states[rhs].exists(lhs)) begin
      return NEVER;
    end
    else if (!m_recur_states[rhs][lhs].exists(recursion)) begin
      return NEVER;
    end
    else begin
      return m_recur_states[rhs][lhs][recursion];
    end
  endfunction
endclass
endpackage
module top; endmodule
