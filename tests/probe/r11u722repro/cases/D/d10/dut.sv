module m #(parameter int W = 8) (input logic [3:0] a, output logic [W-1:0] o);
  localparam logic [3:0] P = 4'ha;
  if (1) begin : g
    logic [W-1:0] v;
    assign v = {P, 4'h5};
    assign o = v;
  end
endmodule
module dut (input logic [3:0] a, output logic [7:0] o);
  m u (.a(a), .o(o));
endmodule
