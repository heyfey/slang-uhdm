class C;
  function int get();
    return 5;
  endfunction
endclass
module top(output logic o);
  C c;
  initial o = c.get[0];
endmodule
