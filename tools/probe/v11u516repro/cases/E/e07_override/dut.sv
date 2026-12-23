module sub #(parameter logic [3:0][7:0] T = {8'h1, 8'h2, 8'h3, 8'h4}) (output logic [7:0] y);
  assign y = T[1];
endmodule
module dut(output logic [7:0] y1, y2);
  sub #(.T(32'h05060708)) u1(.y(y1));
  sub u2(.y(y2));
endmodule
