parameter logic [1:0] UC = 2'b10;
parameter logic [3:0] UX = {UC, 2'b01};
module dut (input logic [3:0] i, output logic o);
  assign o = (i == UX);
endmodule
