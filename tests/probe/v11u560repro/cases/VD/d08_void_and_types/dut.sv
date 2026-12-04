import "DPI-C" function void nv();
import "DPI-C" function chandle mk();
import "DPI-C" function string nm(chandle h);
import "DPI-C" function byte by(input byte b);
import "DPI-C" function real rr(real x);
module top;
  chandle h;
  string s;
  initial begin nv(); h = mk(); s = nm(h); end
endmodule
