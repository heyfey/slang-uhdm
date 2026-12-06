module subp #(parameter W = 1)(input logic [W-1:0] a, output logic [W-1:0] y);
  assign y = a;
endmodule
module dut(input logic [3:0] x, output logic [3:0] o);
  parameter P = 1;
  if (P) begin
    for (genvar i = 0; i < 2; i++) begin : arr
      subp #(.W(2)) u(.a(x[2*i +: 2]), .y(o[2*i +: 2]));
    end
  end
endmodule
