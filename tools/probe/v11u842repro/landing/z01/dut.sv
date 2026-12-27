module leaf (input logic a, output logic y);
  assign y = ~a;
endmodule
module unused_leaf (input logic a, output logic y);
  assign y = a;
endmodule
module mid #(parameter bit USE = 1) (input logic a, output logic y);
  if (USE) begin : g
    leaf u (.a(a), .y(y));
  end else begin : h
    unused_leaf u (.a(a), .y(y));
  end
endmodule
module top_a (input logic a, output logic y);
  mid #(.USE(1)) m (.a(a), .y(y));
endmodule
module top_b (input logic a, output logic y);
  mid m (.a(a), .y(y));
endmodule
