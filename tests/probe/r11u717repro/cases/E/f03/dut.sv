module dut #(parameter int W = 31, parameter logic [W-1:0] P = 31'h10000001) (output logic [31:0] o);
  function automatic [31:0] f(input logic [31:0] k);
    integer j; logic [31:0] acc;
    begin
      acc = 0;
      for (j = 1; j < 31; j = j + 1)
        if (P[j]) acc = acc + j;
      f = acc + k;
    end
  endfunction
  for (genvar n = 0; n < 2; n++) begin : gen
    logic [31:0] m;
    assign m = f(n);
  end
  assign o = gen[1].m;
endmodule
