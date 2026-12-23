module dut #(parameter int W = 31, parameter logic [7:0] Q = 8'h24) (output logic [31:0] o);
  function automatic [31:0] g(input logic [31:0] k);
    integer j; logic [31:0] acc; acc = 0; j = 0; while (j < 8) begin acc = acc + W; j = j + 1; end return acc + k;
  endfunction
  for (genvar n = 0; n < 2; n++) begin : gen
    logic [31:0] m;
    assign m = g(n);
  end
  assign o = gen[1].m;
endmodule
