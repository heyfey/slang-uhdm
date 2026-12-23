module dut #(parameter logic [0:7] Q = 8'b0010_0100) (output logic [31:0] o);
  function automatic [31:0] g(input logic [31:0] k);
    integer j; logic [31:0] acc;
    begin
      acc = 0;
      for (j = 0; j < 8; j = j + 1)
        if (Q[j]) acc = acc + j;
      g = acc + k;
    end
  endfunction
  for (genvar n = 0; n < 2; n++) begin : gen
    logic [31:0] m;
    assign m = g(n);
  end
  assign o = gen[1].m;
endmodule
