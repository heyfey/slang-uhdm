module child #(parameter bit [1:0][15:0] P = 32'h0) (output logic [15:0] o);
  assign o = P[1];
endmodule
module dut (output logic [15:0] o);
  function automatic bit [1:0][15:0] mk(int n);
    bit [1:0][15:0] l;
    l = '0;
    l[1] = 16'(n);
    return l;
  endfunction
  child #(.P(mk(9))) u (.o(o));
endmodule
