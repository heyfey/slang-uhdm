package p;
class obj_c; endclass
class pol;
  local obj_c m_stack[$];
  virtual function void push_active_object(obj_c obj);
    if (obj != null)
      m_stack.push_front(obj);
    else
      $display("null");
  endfunction
endclass
endpackage
module top; endmodule
