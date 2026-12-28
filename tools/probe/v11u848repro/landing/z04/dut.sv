package pk848; typedef enum logic [1:0] {\E.0 , \E+1 } \e_t! ; localparam int \K/1 = 3; endpackage
interface \if#1 ; logic \d<0> ; modport \mp> (input \d<0> ); endinterface
module y04(output logic [1:0] e, output int k, output logic q);
  import pk848::*;
  \if#1 \bus[1] ();
  \e_t! st = \E+1 ;
  assign e = st;
  assign k = pk848::\K/1 ;
  assign q = \bus[1] .\d<0> ;
endmodule
