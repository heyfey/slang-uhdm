module dut #(parameter int W = 31, parameter logic [7:0] Q = 8'h24) (output logic [31:0] o);
  function automatic [31:0] g(input logic [31:0] k);
    logic [31:0] acc; acc = 0; if (Q[2]) acc = 1; else acc = 2; return acc + k;
  endfunction
  for (genvar n = 0; n < 2; n++) begin : gen
    logic [31:0] m;
    assign m = g(n);
  end
  assign o = gen[1].m;
endmodule
