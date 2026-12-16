
(function(){
    var resultModal=document.getElementById('spmMotorResultModal');
    if(resultModal){
        // Render the dialog as a direct child of <body> so site containers,
        // transforms and overflow rules cannot clip or bury the fixed overlay.
        if(resultModal.parentNode!==document.body){document.body.appendChild(resultModal);}
        resultModal.hidden=false;
        document.documentElement.classList.add('spm-motor-modal-open');
        document.body.classList.add('spm-motor-modal-open');
        var resetUrl=resultModal.getAttribute('data-reset-url')||'rekomendasi-ban.php';
        var closeModal=function(){
            resultModal.classList.add('is-closing');
            document.documentElement.classList.remove('spm-motor-modal-open');
            document.body.classList.remove('spm-motor-modal-open');
            window.setTimeout(function(){window.location.assign(resetUrl);},140);
        };
        resultModal.querySelectorAll('[data-motor-modal-close]').forEach(function(button){button.addEventListener('click',closeModal);});
        resultModal.addEventListener('click',function(event){if(event.target===resultModal)closeModal();});
        document.addEventListener('keydown',function(event){if(event.key==='Escape'&&!resultModal.hidden)closeModal();});
        var firstClose=resultModal.querySelector('[data-motor-modal-close]');
        if(firstClose){try{firstClose.focus({preventScroll:true});}catch(e){firstClose.focus();}}
    }
    // A non-empty database image path may still point to a missing file.
    // Reveal the designed tyre fallback instead of showing a broken-image icon.
    document.querySelectorAll('.spm-motor-modal-product-media img.spm-motor-tyre-image').forEach(function(img){
        var showFallback=function(){
            img.hidden=true;
            var fallback=img.parentElement.querySelector('.spm-motor-product-fallback');
            if(fallback) fallback.hidden=false;
        };
        img.addEventListener('error',showFallback,{once:true});
        if(img.complete&&img.naturalWidth===0) showFallback();
    });
    document.querySelectorAll('.spm-motor-modal-bike-image img[data-image-fallbacks]').forEach(function(img){
        var candidates=[];try{candidates=JSON.parse(img.dataset.imageFallbacks||'[]');}catch(e){}
        var next=0;
        var advanceImage=function(){
            if(next<candidates.length){var candidate=candidates[next++];if(candidate&&candidate!==img.src){img.src=candidate;return;}}
            img.hidden=true;var fallback=img.parentElement.querySelector('.spm-motor-bike-fallback');if(fallback)fallback.hidden=false;
        };
        img.addEventListener('error',advanceImage);
        // Handle a fast 404 that happened before this inline script attached.
        if(img.complete&&img.naturalWidth===0)advanceImage();
    });
    var brand=document.getElementById('spmMotorBrand');
    var model=document.getElementById('spmMotorModel');
    var search=document.getElementById('spmMotorSearch');
    if(brand&&model){
        var selected=model.value;
        var filterModels=function(keep){
            var query=search?(search.value||'').trim().toLocaleLowerCase('id-ID'):'';
            Array.prototype.forEach.call(model.options,function(option,index){
                if(index===0)return;
                var show=option.dataset.brand===brand.value && (!query || (option.dataset.model||'').toLocaleLowerCase('id-ID').indexOf(query)!==-1);
                option.hidden=!show;
                option.disabled=!show;
            });
            var currentOption=model.options[model.selectedIndex];
            if(currentOption&&currentOption.value&&currentOption.disabled)model.value='';
            if(keep&&selected&&Array.prototype.some.call(model.options,o=>o.value===selected&&!o.disabled))model.value=selected;
        };
        filterModels(true);
        brand.addEventListener('change',function(){selected='';model.value='';if(search)search.value='';filterModels(false);});
        if(search)search.addEventListener('input',function(){filterModels(false);});
        model.addEventListener('change',function(){selected=model.value;});
    }
    var filters=document.querySelectorAll('[data-motor-filter]');
    var cards=document.querySelectorAll('[data-motor-categories]');
    filters.forEach(function(button){button.addEventListener('click',function(){var value=button.dataset.motorFilter;filters.forEach(function(item){item.classList.toggle('is-active',item===button);});cards.forEach(function(card){var cats=(card.dataset.motorCategories||'').split('|');card.hidden=value!=='all'&&cats.indexOf(value)===-1;});});});
})();
