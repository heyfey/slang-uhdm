package t;
  localparam int R = 5;
  function logic [31:0] f();
    f = R;
  endfunction
endpackage
module dut (output logic [31:0] a);
  assign a = t::f();
endmodule
