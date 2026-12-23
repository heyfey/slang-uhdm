module top(output logic [3:0] o);
  function automatic logic [3:0] fn();
    begin : b
      logic [3:0] fv = '1;
      return fv;
    end
  endfunction
  assign o = fn();
endmodule
