{ pkgs, ... }:
let
  python = pkgs.python313;
in
{
  environment.systemPackages = [
    (python.withPackages (
      ps: with ps; [
        # Automation and CAN
        celery
        cantools
        canopen

        # Core
        numpy
        loguru
        qrcode
        isort
        environs
        virtualenv
        sh
        av
        # pipx # buggy in 1.8.0 with python 3.14
        ninja

        # Data science
        matplotlib
        mpmath
        pandas
        scikit-learn
        scipy
        sympy
        seaborn

        # LLM
        unsloth
        transformers
        datasets
        peft
        trl
        torch

        # Testing and documentation
        pytest
        pytest-bdd
        sphinx
        robotframework
        robotframework-seleniumlibrary
        robotframework-requests
        robotframework-pythonlibcore
        robotframework-databaselibrary
        robotframework-assertion-engine

        # Web
        flask
        fastapi
        uvicorn
        requests
        scrapy
        beautifulsoup4
        boto3
        internetarchive
      ]
    ))
  ];
}
