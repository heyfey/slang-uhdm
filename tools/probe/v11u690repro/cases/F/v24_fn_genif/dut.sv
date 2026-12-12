module top #(parameter int K = 2) (output logic o);
  function automatic bit f(int a);
    return a == 2;
  endfunction
  if (K > 0) begin : h
    localparam bit H = f(K);
    assign o = H;
  end
endmodule
