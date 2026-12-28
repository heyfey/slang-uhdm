module \9leaf (input wire \in+1 , output wire \out.q );
  assign \out.q = ~\in+1 ;
endmodule
module y01(input wire [3:0] \$a , output wire [3:0] \b[0] , output wire c);
  wire \1w = \$a [0];
  wire [3:0] \x-y ;
  parameter \P#1 = 2;
  localparam \L::2 = \P#1 + 1;
  assign \x-y = \$a << \P#1 ;
  assign \b[0] = \x-y ;
  \9leaf \u.0 (.\in+1 (\1w ), .\out.q (c));
endmodule
