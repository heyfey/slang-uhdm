package p;
class printer_c; endclass
virtual class elem_base;
  int _action;
  function void print(printer_c printer);
    if (_action & 3)
      do_print(printer);
  endfunction : print
  pure virtual function void do_print(printer_c printer);
endclass
endpackage
module top; endmodule
