package pk;
  parameter logic [7:0] PK = 8'hA5;
endpackage
import pk::*;
module dut #(parameter int W = 8, parameter logic [7:0] P = 8'hA5) (output logic [31:0] o [4]);
  localparam logic [7:0] L = 8'h5A;
  function automatic [31:0] f(input logic [31:0] k);
    if (PK[1]) f = k + 1;
    else f = k;
  endfunction
  for (genvar n = 0; n < 3; n++) begin : gen
    assign o[n] = f(n);
  end
  assign o[3] = f(32'd2);
endmodule
module top(output logic [31:0] o0 [4], output logic [31:0] o1 [4]);
  dut u0 (.o(o0));
  dut #(.W(4), .P(8'h0F)) u1 (.o(o1));
endmodule
