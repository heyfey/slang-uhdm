parameter logic [7:0] P = 8'hA5;
module top(output logic [3:0] o, output logic [3:0] p);
  assign {o, p} = P;
endmodule
