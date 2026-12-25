module top(input logic c, a, output logic y);
  always @(posedge c) begin
    (* k = "v" *) y <= a;
  end
endmodule
