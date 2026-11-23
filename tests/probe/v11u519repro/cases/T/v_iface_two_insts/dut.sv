interface ifc #(parameter int N = 1);
  function automatic int f(input int x);
    return x * 3;
  endfunction
  localparam int P = f(N);
  logic [7:0] d;
endinterface
module dut(output logic [7:0] y);
  ifc #(.N(2)) i();
  ifc j();
  assign i.d = 8'd1;
  assign j.d = 8'd2;
  assign y = i.d ^ j.d;
endmodule
