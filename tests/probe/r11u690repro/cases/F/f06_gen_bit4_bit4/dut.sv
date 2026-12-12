module top (output logic [2:0] o);
  function automatic bit [3:0] f(int n);
    return n == 2;
  endfunction
  for (genvar i = 0; i < 3; ++i) begin : g
    localparam bit [3:0] L = f(i);
    assign o[i] = L;
  end
endmodule
