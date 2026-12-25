module top(input logic a, output logic y);
  parameter P = 1;
  (* k = "v" *) if (P) begin : g
    assign y = a;
  end
endmodule
