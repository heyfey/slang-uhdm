module m #(parameter int D = 3) (input logic c, output logic o);
  if (1) begin : g
    localparam type LT = logic [3:0];
    LT [D-1:0] v;
    always_ff @(posedge c) v <= '0;
    assign o = ^v;
  end
endmodule
module top (input logic c, output logic o);
  m u (.c(c), .o(o));
endmodule
