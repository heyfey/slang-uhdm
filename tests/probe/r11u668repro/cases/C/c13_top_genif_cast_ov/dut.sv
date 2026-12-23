module dec #(parameter int N = 4) (input logic [1:0] i, output logic [N-1:0] o);
  if (N == 1) begin : one
    assign o = 1'b1;
  end else begin : many
    assign o = (N)'(1'b1 << i);
  end
endmodule
module top (input logic [1:0] i, output logic [7:0] o, output logic [3:0] p);
  dec #(.N(8)) u (.i(i), .o(o));
  dec v (.i(i), .o(p));
endmodule
