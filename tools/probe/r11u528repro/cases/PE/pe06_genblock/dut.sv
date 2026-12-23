package p;
  parameter logic [3:0][7:0] T = {8'h11, 8'h22, 8'h33, 8'h44};
endpackage
module top(output logic [7:0] a);
  if (1) begin : g
    assign a = p::T[3];
  end
endmodule
