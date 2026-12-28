class D #(type T);
  int k;
  function void set(); k = 1; endfunction
endclass
module top (output logic [7:0] y);
  assign y = 8'd1;
endmodule
