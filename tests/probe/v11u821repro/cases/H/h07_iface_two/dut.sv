interface ifc;
  function automatic int f(); int b; b = 2; return b; endfunction
  localparam logic [7:0] P = f();
  logic [7:0] s;
endinterface
module dut(output logic [7:0] y);
  ifc i0 ();
  ifc i1 ();
  assign y = 8'd0;
endmodule
