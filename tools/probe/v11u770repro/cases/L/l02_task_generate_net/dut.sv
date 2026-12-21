package p;
  int tab[3];
  task automatic t();
    foreach (tab[k]) tab[k] = k;
  endtask
endpackage
import p::*;
module leaf(input k);
endmodule
module top;
  wire k;
  for (genvar g = 0; g < 3; g++) begin : gen
    wire k;
    leaf u(.k(k));
  end
endmodule
