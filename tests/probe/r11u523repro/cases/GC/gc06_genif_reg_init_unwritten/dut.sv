module top #(parameter T = "G") (input logic d, output logic [3:0] q);
  if (T == "X") begin
    assign q = {4{d}};
  end else begin
    logic [3:0] r = 4'h9;
    assign q = r;
  end
endmodule
