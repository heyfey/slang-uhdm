module top(input logic a, output logic y);
  parameter P = 1;
  if (P) begin : g
    (* keep = 1, mark = "s" *) logic [3:0] v;
    (* dont_touch *) wire w = a;
    case (P)
      1: begin : c
        (* k2 *) integer i;
      end
    endcase
    assign v = {4{w}};
  end
  assign y = g.v[0];
endmodule
