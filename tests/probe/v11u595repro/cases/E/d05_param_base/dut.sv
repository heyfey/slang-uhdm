interface class Pb #(type T = int);
endclass
interface class Qb;
endclass
interface class Top extends Qb, Pb#(bit);
endclass
module top;
endmodule
