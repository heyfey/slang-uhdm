module sub (input logic [7:0] b);
endmodule

module top (input logic [7:0] x, y, input logic s);
  localparam int P = 1;
  case (P)
    1: begin : G
    sub u (.b('{default: 1'b1}));
    end
  endcase
endmodule
