interface bus_if; logic [3:0] v; modport m(input v); endinterface
module cons(bus_if.m b, output logic [3:0] o);
  assign o = b.v;
endmodule

module dut #(parameter N = 2) (input clk, input [3:0] d,
                               output [N-1:0][3:0] q);
  logic [3:0] w;
  if (N == 0) begin assign q = '0; end
  else begin
    for (genvar i = 0; i < N; i++)
      begin : arr
        bus_if bi();
        assign bi.v = d;
        cons c(.b(bi), .o(q[i]));
      end
  end
endmodule
