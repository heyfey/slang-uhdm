module top(output logic [3:0] o);
  function automatic logic [3:0] fn();
    begin : b
      enum logic [1:0] {FB0, FB1} [1:0] fv;
      fv = '1;
      return fv;
    end
  endfunction
  assign o = fn();
endmodule
