module dut #(parameter int W = 31, parameter logic [7:0] Q = 8'h24) (output logic [31:0] o);
  localparam logic [7:0] L = 8'h24;
  function automatic [31:0] g(input logic [31:0] k);
    integer j; logic [31:0] acc;
    begin
      acc = 0;
      for (j = 0; j < 8; j = j + 1)
        if (Q > 3) acc = acc + j;
      g = acc + k;
    end
  endfunction
  for (genvar n = 0; n < 2; n++) begin : gen
    logic [31:0] m;
    assign m = g(n);
  end
  assign o = gen[1].m;
endmodule
