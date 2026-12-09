module mm;
  function automatic logic [3:0] g(input logic [3:0] x);
    return x;
  endfunction
endmodule
module top(input logic [3:0] i, output logic [3:0] o);
  mm a[2]();
  assign o = a[1].g(i);
endmodule
