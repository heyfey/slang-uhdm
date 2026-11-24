module top #(parameter T = "G") (input logic d, output logic q);
  if (T == "X") begin
    assign q = d;
  end else begin
    wire w;
    assign w = ~d;
    assign q = w;
  end
endmodule
