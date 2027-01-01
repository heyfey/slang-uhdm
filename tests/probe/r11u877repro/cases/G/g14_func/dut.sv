module top #(parameter P = 1) (input logic a, output logic b);
  function automatic logic f(input logic x);
    begin
      return x;
    end
  endfunction
  if (P == 1) begin
    assign b = f(a);
  end
endmodule
