!(import! &self nestMain)
!(add-atom &nest (Inheritance Abe (Inheritance (Name Ayele) Be)))
!(add-atom &nest (Inheritance Sara (Inheritance (Name Ayele) Be)))
!(add-atom &nest (Inheritance Lily (Inheritance (Name Kebede) Be)))
!(add-atom &nest (Inheritance Allen man))

!(println! (shapes (nested-shapes &nest)))
!(println! (mined (once (nested-miner &nest 2))))
