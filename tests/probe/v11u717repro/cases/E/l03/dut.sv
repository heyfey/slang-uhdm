module dut #(parameter int W = 8, parameter logic [7:0] P = 8'hA5) (output logic [31:0] o [4]);
  localparam logic [7:0] L = 8'h5A;
  function automatic [31:0] f(input logic [31:0] k);
    logic [3:0] j;
    logic [31:0] acc;
    acc = 0;
    for (j = 0; j < 4; j = j + 1)
      if (P[j]) acc = acc + 1;
    f = acc + k;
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
