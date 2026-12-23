module dut #(parameter int W = 31, parameter logic [7:0] Q = 8'h24) (output logic [31:0] o);
  function automatic [31:0] g(input logic [31:0] k);
    integer j; logic [31:0] acc; acc = 0; for (j = 8; j < 8; j = j + 1) if (Q[j]) acc = acc + j; return acc + k;
  endfunction
  for (genvar n = 0; n < 2; n++) begin : gen
    logic [31:0] m;
    assign m = g(n);
  end
  assign o = gen[1].m;
endmodule
