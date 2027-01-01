// landing 877 z02: escaped identifiers as instance, net and block names, read through the hierarchy
module leaf ();
  reg \r.q ;
  wire \w-1 = \r.q ;
endmodule
module top ();
  leaf \u$1 ();
  leaf \u.2 ();
  wire a = \u$1 .\w-1 ;
  initial begin : \blk+0
    reg t;
    t = \u.2 .\r.q ;
    $display("%b", \u$1 .\r.q );
  end
endmodule
