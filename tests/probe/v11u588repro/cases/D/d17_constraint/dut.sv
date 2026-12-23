class C;
rand int a[4];
constraint k { foreach (a[i]) a[i] < i; }
endclass
module top;
C c;
endmodule
