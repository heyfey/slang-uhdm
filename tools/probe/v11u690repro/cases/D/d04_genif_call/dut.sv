module top #(parameter int K = 2) (output logic [31:0] o);
  function automatic int f(int a);
    return a * 3;
  endfunction
  if (K > 1) begin : h
    localparam int L = f(K);
    assign o = L;
  end
endmodule
