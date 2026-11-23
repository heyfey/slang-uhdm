interface ifc;
  function automatic int f(input int x);
    return x * 3;
  endfunction
  localparam int P = f(2);
  logic [7:0] d;
endinterface
module dut(output logic [7:0] y);
  ifc i();
  assign i.d = 8'd1;
  assign y = i.d;
endmodule
