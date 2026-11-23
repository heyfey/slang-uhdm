module dut #(parameter N = 4) (input logic [1:0] s, output logic [N-1:0] o);
  function automatic [N-1:0] onehot(input [1:0] i);
    integer k;
    begin
      onehot = {N{1'b0}};
      for (k = 0; k < N; k = k + 1)
        if (k == i) onehot[k] = 1'b1;
    end
  endfunction
  assign o = onehot(s);
endmodule
